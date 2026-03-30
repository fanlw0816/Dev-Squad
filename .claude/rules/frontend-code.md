---
paths:
  - "src/frontend/**"
  - "web/**"
  - "client/**"
  - "frontend/**"
---

# Frontend Code Rules

- Component files: PascalCase for classes, camelCase for utilities
- No inline styles — use CSS modules, styled-components, or external stylesheets
- State mutations must go through defined state management pattern (Redux/Vuex/Context)
- API calls must use centralized client layer, not scattered fetch/axios
- Every component must have prop types or TypeScript definitions
- No hardcoded API URLs — use environment configuration
- No console.log in production code — use proper logging utility
- All user-facing text must be localizable (no hardcoded strings in JSX)
- Images and assets must be optimized (no >500KB images in bundle)

## Examples

**Correct** (component with prop types):
```jsx
function UserCard({ name, email, avatarUrl }) {
  return (
    <div className="user-card">
      <img src={avatarUrl} alt={name} />
      <h3>{name}</h3>
      <p>{email}</p>
    </div>
  );
}

UserCard.propTypes = {
  name: PropTypes.string.isRequired,
  email: PropTypes.string.isRequired,
  avatarUrl: PropTypes.string,
};
```

**Incorrect** (inline styles, hardcoded URL, no prop types):
```jsx
// VIOLATION: inline styles
// VIOLATION: hardcoded API URL
// VIOLATION: no prop types
function UserCard(props) {
  return (
    <div style={{ padding: '10px', background: '#fff' }}>
      <img src={`http://localhost:3000${props.avatar}`} />
    </div>
  );
}
```