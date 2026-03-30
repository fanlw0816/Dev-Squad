# [Resource Name] API

> **Status**: Draft | Review | Approved | Deprecated
> **Version**: 1.0
> **Last Updated**: YYYY-MM-DD

## Overview

[One paragraph describing what this API provides and why it exists.]

## Base URL

```
/api/v1/[resource]
```

## Authentication

| Endpoint Group | Auth Required | Method |
|----------------|---------------|--------|
| All endpoints | Yes | Bearer Token |

## Endpoints

### GET /{resource}

List all resources with pagination.

**Query Parameters:**

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| page | int | No | 1 | Page number |
| limit | int | No | 20 | Items per page (max 100) |
| sort | string | No | created_at | Sort field |
| order | string | No | desc | Sort order (asc/desc) |

**Response:**

```json
{
  "data": [
    {
      "id": "string",
      "field1": "type",
      "field2": "type"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "total_pages": 5
  }
}
```

---

### POST /{resource}

Create a new resource.

**Request Body:**

```json
{
  "field1": "required type",
  "field2": "optional type"
}
```

**Response:**

```json
{
  "id": "string",
  "field1": "type",
  "field2": "type",
  "created_at": "ISO8601"
}
```

**Status Codes:**

| Code | Meaning |
|------|---------|
| 201 | Created successfully |
| 400 | Validation error |
| 401 | Unauthorized |
| 409 | Conflict (e.g., duplicate) |

---

### GET /{resource}/{id}

Get a single resource by ID.

**Response:**

```json
{
  "id": "string",
  "field1": "type",
  "field2": "type",
  "created_at": "ISO8601",
  "updated_at": "ISO8601"
}
```

**Status Codes:**

| Code | Meaning |
|------|---------|
| 200 | Success |
| 401 | Unauthorized |
| 404 | Not found |

---

### PUT /{resource}/{id}

Update an existing resource.

**Request Body:**

```json
{
  "field1": "new value",
  "field2": "new value"
}
```

**Response:**

```json
{
  "id": "string",
  "field1": "updated value",
  "field2": "updated value",
  "updated_at": "ISO8601"
}
```

---

### DELETE /{resource}/{id}

Delete a resource.

**Response:** 204 No Content

**Status Codes:**

| Code | Meaning |
|------|---------|
| 204 | Deleted successfully |
| 401 | Unauthorized |
| 404 | Not found |

---

## Error Response Format

All errors follow this format:

```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {}
  }
}
```

## Error Codes

| Code | HTTP Status | Description |
|------|-------------|-------------|
| VALIDATION_ERROR | 400 | Request body validation failed |
| UNAUTHORIZED | 401 | Missing or invalid authentication |
| FORBIDDEN | 403 | Authenticated but not permitted |
| NOT_FOUND | 404 | Resource does not exist |
| CONFLICT | 409 | Resource already exists or state conflict |
| RATE_LIMITED | 429 | Too many requests |
| INTERNAL_ERROR | 500 | Server error |

## Rate Limiting

| Plan | Requests/minute |
|------|-----------------|
| Default | 60 |
| Premium | 300 |

Headers returned:
- `X-RateLimit-Limit`
- `X-RateLimit-Remaining`
- `X-RateLimit-Reset`

## Dependencies

| Dependency | Type | Description |
|------------|------|-------------|
| Database | PostgreSQL | Persistent storage |
| Cache | Redis | Response caching |
| Queue | RabbitMQ | Async processing |

## Changelog

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | YYYY-MM-DD | Initial release |