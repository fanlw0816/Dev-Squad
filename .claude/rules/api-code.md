---
paths:
  - "src/backend/api/**"
  - "routes/**"
  - "controllers/**"
  - "api/**"
---

# API Code Rules

- All endpoints must have request validation (Pydantic/Schema)
- Error response format must be consistent: `{"error": {"code": "...", "message": "..."}}`
- No hardcoded configuration — use environment variables or config files
- Every endpoint must have API documentation comment/docstring
- Authentication logic must be in middleware layer, not in business code
- Rate limiting configuration must be documented
- All endpoints must return proper HTTP status codes (200, 201, 400, 401, 403, 404, 500)
- No business logic in controllers — delegate to service layer
- Database transactions must be properly scoped and rolled back on error

## Examples

**Correct** (FastAPI with validation and docs):
```python
from pydantic import BaseModel, EmailStr
from fastapi import HTTPException, status

class UserCreate(BaseModel):
    email: EmailStr
    name: str
    password: str

@router.post("/users", status_code=status.HTTP_201_CREATED)
async def create_user(user: UserCreate):
    """
    Create a new user.

    Args:
        user: User creation data with email, name, and password

    Returns:
        Created user object

    Raises:
        400: Invalid input data
        409: Email already exists
    """
    try:
        return await user_service.create(user)
    except DuplicateEmailError:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail={"code": "EMAIL_EXISTS", "message": "Email already registered"}
        )
```

**Incorrect** (no validation, hardcoded config, logic in controller):
```python
# VIOLATION: no request validation
# VIOLATION: hardcoded database URL
# VIOLATION: business logic in controller
@router.post("/users")
async def create_user(request):
    db_url = "postgresql://localhost:5432/mydb"  # WRONG
    user = request.json()
    # Direct DB call in controller
    await db.execute(f"INSERT INTO users VALUES ('{user['email']}')")  # SQL injection risk
    return user
```