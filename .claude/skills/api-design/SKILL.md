---
name: api-design
description: "Guided API design workflow — from requirements to documented API specification."
argument-hint: "[API name or description]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, AskUserQuestion
---

# API Design Workflow

Design a RESTful API endpoint or set of endpoints following best practices.

---

## Workflow

### Phase 1: Understand Requirements

1. Ask the user:
   - "What functionality should this API provide?"
   - "Who are the consumers? (frontend, mobile, other services, external)"
   - "What data entities are involved?"

2. Read any existing related code:
   - Similar endpoints for patterns
   - Service layer for business logic
   - Database models for data structure

---

### Phase 2: Design the API

Ask the following questions one at a time:

1. **Resource naming**: "What should the resource be called? (e.g., users, orders, products)"

2. **Endpoints needed**: Present options:
   - Full CRUD (GET, POST, PUT, DELETE)
   - Read-only (GET list, GET detail)
   - Custom actions (POST /resource/{id}/action)

3. **Authentication**: "Should this be public, authenticated, or role-restricted?"

4. **Data shape**: "What fields should be in the request body? What in the response?"

---

### Phase 3: Document the Design

Create an API specification document with these sections:

```markdown
# [Resource Name] API

## Endpoints

### GET /{resource}
- Description: List all resources
- Auth: Required/Optional/None
- Query params: page, limit, filters
- Response: { "data": [...], "total": N, "page": N }

### POST /{resource}
- Description: Create new resource
- Auth: Required
- Request body: { "field1": "type", ... }
- Response: { "id": "...", ... }
- Errors: 400 (validation), 401 (unauth), 409 (conflict)

### GET /{resource}/{id}
- Description: Get single resource
- Auth: Required/Optional/None
- Response: { "id": "...", "field1": "...", ... }
- Errors: 404 (not found)

### PUT /{resource}/{id}
- Description: Update resource
- Auth: Required
- Request body: { "field1": "new_value", ... }
- Response: { "id": "...", ... }
- Errors: 400, 401, 404

### DELETE /{resource}/{id}
- Description: Delete resource
- Auth: Required
- Response: 204 No Content
- Errors: 401, 404

## Error Codes

| Code | Message | Scenario |
|------|---------|----------|
| VALIDATION_ERROR | Invalid input data | Request body validation failed |
| NOT_FOUND | Resource not found | ID doesn't exist |
| UNAUTHORIZED | Authentication required | Missing or invalid token |

## Dependencies

- Service: [ServiceName]
- Database: [TableName]
- Events: [Event topics if applicable]
```

---

### Phase 4: User Approval

Show the API spec and ask:
> "Does this API design look correct? Should I save it to `docs/api/[resource]-api.md`?"

Wait for approval before writing.

---

### Phase 5: Hand Off

After approval:
- Save the spec document
- Offer: "Would you like to proceed with implementation? Run `/feature-plan` to coordinate frontend and backend work."