# [Service Name]

> **Status**: Draft | Review | Approved | Deprecated
> **Owner**: [Team/Person]
> **Last Updated**: YYYY-MM-DD

## Purpose

[One paragraph explaining what this service does and why it exists.]

## Responsibilities

1. [Primary responsibility]
2. [Secondary responsibility]
3. [Supporting responsibility]

## API Surface

### Public Methods

```python
# Example method signatures
async def create_item(item: ItemCreate) -> Item
async def get_item(item_id: str) -> Item
async def update_item(item_id: str, update: ItemUpdate) -> Item
async def delete_item(item_id: str) -> None
```

### Events Published

| Event | Trigger | Payload |
|-------|---------|---------|
| item.created | Item created | `{ item_id, created_at }` |
| item.updated | Item updated | `{ item_id, changes, updated_at }` |
| item.deleted | Item deleted | `{ item_id, deleted_at }` |

### Events Consumed

| Event | Source | Action |
|-------|--------|--------|
| user.created | auth-service | Create default items |

## Dependencies

### Internal Services

| Service | Purpose | Protocol |
|---------|---------|----------|
| auth-service | User authentication | REST |
| notification-service | Send alerts | Message Queue |

### External Services

| Service | Purpose | Fallback |
|---------|---------|----------|
| Stripe | Payment processing | Queue for retry |

### Data Stores

| Store | Purpose | Access Pattern |
|-------|---------|----------------|
| PostgreSQL | Primary data | Read/Write |
| Redis | Cache | Read-heavy |

## Configuration

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| DATABASE_URL | Yes | - | PostgreSQL connection string |
| REDIS_URL | Yes | - | Redis connection string |
| LOG_LEVEL | No | INFO | Logging verbosity |

## Error Handling

| Error Type | HTTP Code | Retry? | Action |
|------------|-----------|--------|--------|
| ValidationError | 400 | No | Return error to client |
| NotFoundError | 404 | No | Return error to client |
| DatabaseError | 500 | Yes | Log, retry, then fail |
| ExternalAPIError | 502 | Yes | Retry with backoff |

## Performance Budget

| Metric | Target | Alert Threshold |
|--------|--------|-----------------|
| P95 Latency | <200ms | >500ms |
| Error Rate | <0.1% | >1% |
| Throughput | 1000 req/s | <500 req/s |

## Testing

### Unit Tests
- All public methods
- Edge cases and error paths
- Minimum 80% coverage

### Integration Tests
- API endpoint tests
- Database integration
- Message queue integration

### Load Tests
- Sustained load at 2x expected traffic
- Spike test at 10x expected traffic

## Deployment

### Health Check

```
GET /health
Response: { "status": "healthy", "checks": { "db": "ok", "cache": "ok" } }
```

### Graceful Shutdown

1. Stop accepting new requests
2. Complete in-flight requests (max 30s)
3. Close database connections
4. Exit

## Monitoring

### Metrics

| Metric | Type | Description |
|--------|------|-------------|
| requests_total | Counter | Total requests processed |
| request_duration | Histogram | Request latency distribution |
| errors_total | Counter | Total errors by type |

### Alerts

| Alert | Condition | Severity |
|-------|-----------|----------|
| HighErrorRate | Error rate > 1% | Critical |
| HighLatency | P95 > 500ms | Warning |
| ServiceDown | Health check fails | Critical |