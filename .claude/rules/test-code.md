---
paths:
  - "tests/**"
  - "test/**"
  - "**/*_test.py"
  - "**/*.test.js"
  - "**/*.spec.js"
  - "**/*.test.ts"
  - "**/*.spec.ts"
---

# Test Code Rules

- Test naming: `test_<function>_<scenario>_<expected_result>` or `describe/it` pattern
- Minimum coverage: API endpoints, business logic, critical paths
- Use fixtures for test data, no inline setup duplication
- Integration tests must clean up resources (database rows, files, etc.)
- Mock external services (APIs, email, messaging) — use real database for integration
- Each test must be independent — no shared mutable state between tests
- Assertions must have meaningful error messages
- Parameterized tests for multiple similar test cases

## Examples

**Correct** (Python test with fixtures and clear naming):
```python
import pytest
from httpx import AsyncClient

@pytest.fixture
async def client():
    async with AsyncClient(app=app, base_url="http://test") as client:
        yield client

@pytest.fixture
async def clean_db():
    """Ensure database is clean before and after each test."""
    await db.truncate_all_tables()
    yield
    await db.truncate_all_tables()

class TestCreateUser:
    """Tests for POST /users endpoint."""

    @pytest.mark.asyncio
    async def test_create_user_valid_data_returns_201(self, client, clean_db):
        """Valid user data should create user and return 201."""
        response = await client.post("/users", json={
            "email": "test@example.com",
            "name": "Test User",
            "password": "securepass123"
        })

        assert response.status_code == 201, f"Expected 201, got {response.status_code}"
        assert response.json()["email"] == "test@example.com"

    @pytest.mark.asyncio
    async def test_create_user_duplicate_email_returns_409(self, client, clean_db):
        """Duplicate email should return 409 conflict."""
        # Create first user
        await client.post("/users", json={
            "email": "test@example.com",
            "name": "Test User",
            "password": "securepass123"
        })

        # Try to create duplicate
        response = await client.post("/users", json={
            "email": "test@example.com",
            "name": "Another User",
            "password": "securepass123"
        })

        assert response.status_code == 409, f"Expected 409 for duplicate email"

    @pytest.mark.asyncio
    @pytest.mark.parametrize("invalid_email", [
        "notanemail",
        "@nodomain.com",
        "no@",
        "",
    ])
    async def test_create_user_invalid_email_returns_400(self, client, clean_db, invalid_email):
        """Invalid email formats should return 400."""
        response = await client.post("/users", json={
            "email": invalid_email,
            "name": "Test User",
            "password": "securepass123"
        })

        assert response.status_code == 400
```

**Correct** (JavaScript test with describe/it pattern):
```javascript
describe('UserService', () => {
  describe('registerUser', () => {
    it('should create user and send welcome email', async () => {
      const user = await userService.registerUser({
        email: 'test@example.com',
        name: 'Test User',
        password: 'securepass123'
      });

      expect(user.id).toBeDefined();
      expect(user.email).toBe('test@example.com');
      expect(emailService.sendWelcome).toHaveBeenCalledWith(
        'test@example.com',
        'Test User'
      );
    });

    it('should throw DuplicateEmailError for existing email', async () => {
      await userService.registerUser({ email: 'test@example.com', ... });

      await expect(
        userService.registerUser({ email: 'test@example.com', ... })
      ).rejects.toThrow(DuplicateEmailError);
    });
  });
});
```

**Incorrect** (shared mutable state, no cleanup, unclear naming):
```python
# VIOLATION: shared mutable state
# VIOLATION: no cleanup
# VIOLATION: unclear test name
shared_user = None

def test_user():
    global shared_user
    shared_user = create_user()  # Shared state between tests
    assert shared_user is not None  # What is this testing?
    # No cleanup - pollutes next test
```