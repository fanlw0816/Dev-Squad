#!/bin/bash
# Dev Squad PreToolUse hook: Validates git commit commands
# Receives JSON on stdin with tool_input.command
# Exit 0 = allow, Exit 2 = block (stderr shown to Claude)

INPUT=$(cat)

# Parse command -- use jq if available, fall back to grep
if command -v jq >/dev/null 2>&1; then
    COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')
else
    COMMAND=$(echo "$INPUT" | grep -oE '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | sed 's/"command"[[:space:]]*:[[:space:]]*"//;s/"$//')
fi

# Only process git commit commands
if ! echo "$COMMAND" | grep -qE '^git[[:space:]]+commit'; then
    exit 0
fi

# Get staged files
STAGED=$(git diff --cached --name-only 2>/dev/null)
if [ -z "$STAGED" ]; then
    exit 0
fi

BLOCKS=""
WARNINGS=""

# Check for hardcoded secrets
SECRET_PATTERNS="password|secret|api_key|apikey|token|credential|private_key"
SRC_FILES=$(echo "$STAGED" | grep -E '\.(py|js|ts|jsx|tsx|yaml|yml|json|env)$')
if [ -n "$SRC_FILES" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if grep -iE "($SECRET_PATTERNS)[[:space:]]*[:=][[:space:]]*['\"][^'\"]+['\"]" "$file" 2>/dev/null; then
                BLOCKS="$BLOCKS\nBLOCKED: $file may contain hardcoded secrets"
            fi
        fi
    done <<< "$SRC_FILES"
fi

# Check API files for request validation
API_FILES=$(echo "$STAGED" | grep -E '(routes|controllers|api|views)/.*\.(py|js|ts)$')
if [ -n "$API_FILES" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            # Check for route definition without validation
            if grep -qE "@(router|app)\.(get|post|put|delete|patch)" "$file" 2>/dev/null; then
                if ! grep -qE "(validate|pydantic|schema|validator|body|Form)" "$file" 2>/dev/null; then
                    WARNINGS="$WARNINGS\nWARNING: $file - API endpoint may lack request validation"
                fi
            fi
        fi
    done <<< "$API_FILES"
fi

# Check Docker files for :latest tag
DOCKER_FILES=$(echo "$STAGED" | grep -E '(Dockerfile|docker-compose)')
if [ -n "$DOCKER_FILES" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if grep -qiE 'image:.*:latest|from.*:latest' "$file" 2>/dev/null; then
                BLOCKS="$BLOCKS\nBLOCKED: $file uses :latest image tag. Use specific version."
            fi
            if grep -qiE 'Dockerfile' <<< "$file"; then
                if ! grep -qiE 'HEALTHCHECK' "$file" 2>/dev/null; then
                    WARNINGS="$WARNINGS\nWARNING: $file missing HEALTHCHECK instruction"
                fi
            fi
        fi
    done <<< "$DOCKER_FILES"
fi

# Check migrations have rollback
MIGRATION_FILES=$(echo "$STAGED" | grep -E 'migrations/')
if [ -n "$MIGRATION_FILES" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if ! grep -qiE "(rollback|down|reverse)" "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nWARNING: $file may be missing rollback documentation"
            fi
        fi
    done <<< "$MIGRATION_FILES"
fi

# Check TODO format
ALL_SRC=$(echo "$STAGED" | grep -E '\.(py|js|ts|jsx|tsx)$')
if [ -n "$ALL_SRC" ]; then
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if grep -nE '(TODO|FIXME|HACK|XXX)[^(]' "$file" 2>/dev/null; then
                WARNINGS="$WARNINGS\nWARNING: $file has TODO/FIXME without owner. Use TODO(name) format."
            fi
        fi
    done <<< "$ALL_SRC"
fi

# Validate JSON files
JSON_FILES=$(echo "$STAGED" | grep -E '\.json$')
if [ -n "$JSON_FILES" ]; then
    PYTHON_CMD=""
    for cmd in python python3 py; do
        if command -v "$cmd" >/dev/null 2>&1; then
            PYTHON_CMD="$cmd"
            break
        fi
    done
    while IFS= read -r file; do
        if [ -f "$file" ]; then
            if [ -n "$PYTHON_CMD" ]; then
                if ! "$PYTHON_CMD" -m json.tool "$file" > /dev/null 2>&1; then
                    BLOCKS="$BLOCKS\nBLOCKED: $file is not valid JSON"
                fi
            fi
        fi
    done <<< "$JSON_FILES"
fi

# Output results
if [ -n "$BLOCKS" ]; then
    echo -e "=== COMMIT BLOCKED ===$BLOCKS" >&2
    exit 2
fi

if [ -n "$WARNINGS" ]; then
    echo -e "=== Commit Warnings ===$WARNINGS\n=======================" >&2
fi

exit 0