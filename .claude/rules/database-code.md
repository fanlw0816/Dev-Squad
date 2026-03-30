---
paths:
  - "migrations/**"
  - "models/**"
  - "db/**"
  - "database/**"
  - "**/models.py"
---

# Database Code Rules

- All schema changes must have migration scripts
- Migration naming convention: `YYYYMMDD_HHMM_description.py` or `V{version}__description.sql`
- No hardcoded connection strings — use environment configuration
- Index creation must document query performance impact
- Redis keys must have namespace prefix: `app:module:key`
- Every migration must have rollback documentation
- Foreign keys must have documented cascade behavior
- Large tables (>1M rows) must consider migration strategy (online vs offline)
- Sensitive data columns must be encrypted at rest

## Examples

**Correct** (proper migration with rollback):
```python
# migrations/20260330_1430_add_user_preferences.py

"""
Migration: Add user preferences table

Rollback:
    DROP TABLE user_preferences;
    DROP INDEX idx_user_prefs_user_id;

Performance Impact:
    - New table, no impact on existing queries
    - Index on user_id for fast lookups
"""

def up(connection):
    connection.execute("""
        CREATE TABLE user_preferences (
            id SERIAL PRIMARY KEY,
            user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
            theme VARCHAR(20) DEFAULT 'light',
            notifications_enabled BOOLEAN DEFAULT true,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );

        CREATE INDEX idx_user_prefs_user_id ON user_preferences(user_id);
    """)

def down(connection):
    connection.execute("""
        DROP INDEX IF EXISTS idx_user_prefs_user_id;
        DROP TABLE IF EXISTS user_preferences;
    """)
```

**Correct** (Redis key namespacing):
```python
# CORRECT: Namespaced keys with TTL
cache_key = f"app:users:{user_id}:profile"
await redis.setex(cache_key, 3600, json.dumps(profile))

# CORRECT: Documented key patterns
"""
Redis Key Patterns:
    app:users:{user_id}:profile     - User profile cache (TTL: 1h)
    app:sessions:{session_id}       - Session data (TTL: 24h)
    app:rate_limit:{ip}:{endpoint}  - Rate limit counters (TTL: 1m)
"""
```

**Incorrect** (hardcoded connection, no rollback):
```python
# VIOLATION: hardcoded connection string
# VIOLATION: no rollback function
def up():
    conn = psycopg2.connect("postgresql://admin:pass123@localhost/db")  # WRONG
    conn.execute("CREATE TABLE user_preferences (...)")  # No rollback documented
```