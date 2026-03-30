---
paths:
  - "src/backend/services/**"
  - "services/**"
  - "src/services/**"
---

# Service Layer Rules

- Clear service boundaries — no cross-service direct calls (use API or messaging)
- Use dependency injection for service composition
- Service methods must be unit-testable (no internal state, inject dependencies)
- Document dependencies at class level
- Async operations must have explicit error handling
- Services must not access request context directly (pass data as parameters)
- External API calls must have timeout and retry configuration
- Database operations must be scoped to single transaction per request

## Examples

**Correct** (dependency injection, clear boundaries):
```python
class UserService:
    """
    User business logic service.

    Dependencies:
        - user_repository: Database access for users
        - email_service: Email sending service
        - cache: Redis cache for session data
    """

    def __init__(
        self,
        user_repository: UserRepository,
        email_service: EmailService,
        cache: CacheService,
    ):
        self._users = user_repository
        self._email = email_service
        self._cache = cache

    async def register_user(self, email: str, name: str, password: str) -> User:
        """Register a new user and send welcome email."""
        # Validate business rules
        if await self._users.exists_by_email(email):
            raise DuplicateEmailError(email)

        # Create user
        user = await self._users.create(email, name, password)

        # Send welcome email (non-blocking)
        await self._email.send_welcome(email, name)

        return user
```

**Incorrect** (cross-service call, internal state):
```python
# VIOLATION: direct cross-service call
# VIOLATION: internal mutable state
class UserService:
    def __init__(self):
        self._cache = {}  # WRONG: mutable internal state

    async def get_order_history(self, user_id):
        # WRONG: direct call to order service
        return await OrderService().get_orders(user_id)
```