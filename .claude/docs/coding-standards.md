# Coding Standards

## General Principles

- All code must be readable and maintainable
- Follow language-specific conventions
- Document public APIs
- Write tests for critical paths
- No hardcoded secrets or configuration

## Language-Specific Standards

### Python

- Use type hints for all function signatures
- Follow PEP 8 style guide
- Use Pydantic for data validation
- Async/await for I/O operations
- Docstrings for public functions

### JavaScript/TypeScript

- Use TypeScript for new code
- Prefer functional components with hooks
- Use const/let, avoid var
- Async/await over Promise chains
- JSDoc/TSDoc for public functions

## Code Review Checklist

- [ ] Code follows naming conventions
- [ ] No hardcoded values (use config)
- [ ] Error handling is comprehensive
- [ ] Tests cover critical paths
- [ ] Documentation is updated
- [ ] No security vulnerabilities

## Documentation Standards

All design documents must include:
1. Overview
2. Detailed Design
3. Error Handling
4. Dependencies
5. Testing Strategy
6. Performance Considerations